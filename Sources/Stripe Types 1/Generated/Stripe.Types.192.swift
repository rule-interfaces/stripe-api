public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentFlowsAmountDetailsClientResourceTip: Hashable, Sendable, JSON.Coded {
        public var amount: Int64?

        public init(amount: Int64? = nil) {
            self.amount = amount
        }
    }
}
