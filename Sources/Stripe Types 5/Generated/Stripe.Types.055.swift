public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentPagesCheckoutSessionOptionalItem: Hashable, Sendable, JSON.Coded {
        public var price: String
        public var quantity: Int64
        public var adjustableQuantity: Stripe.PaymentPagesCheckoutSessionOptionalItemAdjustableQuantity?

        public init(price: String, quantity: Int64, adjustableQuantity: Stripe.PaymentPagesCheckoutSessionOptionalItemAdjustableQuantity? = nil) {
            self.price = price
            self.quantity = quantity
            self.adjustableQuantity = adjustableQuantity
        }
    }
}
