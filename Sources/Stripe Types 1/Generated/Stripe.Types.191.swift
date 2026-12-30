public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentFlowsAmountDetailsResourceTax: Hashable, Sendable, JSON.Coded {
        public var totalTaxAmount: Int64?

        public init(totalTaxAmount: Int64? = nil) {
            self.totalTaxAmount = totalTaxAmount
        }
    }
}
