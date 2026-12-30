public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentFlowsPrivatePaymentMethodsCardPaymentIntentAmountDetailsLineItemPaymentMethodOptions: Hashable, Sendable, JSON.Coded {
        public var commodityCode: String?

        public init(commodityCode: String? = nil) {
            self.commodityCode = commodityCode
        }
    }
}
