public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentPagesCheckoutSessionShippingOption: Hashable, Sendable, JSON.Coded {
        public var shippingAmount: Int64
        public var shippingRate: Stripe.Expandable<Stripe.ShippingRate>

        public init(shippingAmount: Int64, shippingRate: Stripe.Expandable<Stripe.ShippingRate>) {
            self.shippingAmount = shippingAmount
            self.shippingRate = shippingRate
        }
    }
}
