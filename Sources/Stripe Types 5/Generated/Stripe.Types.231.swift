public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PortalSubscriptionUpdateProduct: Hashable, Sendable, JSON.Coded {
        public var prices: [String]
        public var product: String
        public var adjustableQuantity: Stripe.PortalSubscriptionUpdateProductAdjustableQuantity?

        public init(prices: [String], product: String, adjustableQuantity: Stripe.PortalSubscriptionUpdateProductAdjustableQuantity? = nil) {
            self.prices = prices
            self.product = product
            self.adjustableQuantity = adjustableQuantity
        }
    }
}
