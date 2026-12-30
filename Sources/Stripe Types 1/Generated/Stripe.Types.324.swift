public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentFlowsIndustryMetadataCarRentalDataResourceCarRentalSupplementaryTaxItem: Hashable, Sendable, JSON.Coded {
        public var amount: Int64?
        public var rate: Int64?
        public var type: String?

        public init(amount: Int64? = nil, rate: Int64? = nil, type: String? = nil) {
            self.amount = amount
            self.rate = rate
            self.type = type
        }
    }
}
