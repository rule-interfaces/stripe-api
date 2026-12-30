public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentFlowsPrivatePaymentMethodsKlarnaPaymentIntentAmountDetailsLineItemPaymentMethodOptions: Hashable, Sendable, JSON.Coded {
        public var imageUrl: String?
        public var productUrl: String?
        public var reference: String?
        public var subscriptionReference: String?

        public init(imageUrl: String? = nil, productUrl: String? = nil, reference: String? = nil, subscriptionReference: String? = nil) {
            self.imageUrl = imageUrl
            self.productUrl = productUrl
            self.reference = reference
            self.subscriptionReference = subscriptionReference
        }
    }
}
