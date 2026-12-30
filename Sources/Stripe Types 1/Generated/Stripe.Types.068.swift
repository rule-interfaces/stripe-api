public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingAuthorizationAmountDetails: Hashable, Sendable, JSON.Coded {
        public var atmFee: Int64?
        public var cashbackAmount: Int64?

        public init(atmFee: Int64? = nil, cashbackAmount: Int64? = nil) {
            self.atmFee = atmFee
            self.cashbackAmount = cashbackAmount
        }
    }
}
