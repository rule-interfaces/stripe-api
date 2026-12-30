public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentFlowsPrivatePaymentMethodsCardPresentAmountDetailsLineItemPaymentMethodOptions: Hashable, Sendable, JSON.Coded {
        public var commodityCode: String?

        public init(commodityCode: String? = nil) {
            self.commodityCode = commodityCode
        }
    }
}
