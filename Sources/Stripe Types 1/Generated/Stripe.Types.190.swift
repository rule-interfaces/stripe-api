public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentFlowsAmountDetailsResourceShipping: Hashable, Sendable, JSON.Coded {
        public var amount: Int64?
        public var fromPostalCode: String?
        public var toPostalCode: String?

        public init(amount: Int64? = nil, fromPostalCode: String? = nil, toPostalCode: String? = nil) {
            self.amount = amount
            self.fromPostalCode = fromPostalCode
            self.toPostalCode = toPostalCode
        }
    }
}
