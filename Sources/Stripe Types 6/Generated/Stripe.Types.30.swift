public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentPagesCheckoutSessionShippingCost: Hashable, Sendable, JSON.Coded {
        public var amountSubtotal: Int64
        public var amountTax: Int64
        public var amountTotal: Int64
        public var shippingRate: Stripe.Expandable<Stripe.ShippingRate>?
        public var taxes: [Stripe.LineItemsTaxAmount]?

        public init(amountSubtotal: Int64, amountTax: Int64, amountTotal: Int64, shippingRate: Stripe.Expandable<Stripe.ShippingRate>? = nil, taxes: [Stripe.LineItemsTaxAmount]? = nil) {
            self.amountSubtotal = amountSubtotal
            self.amountTax = amountTax
            self.amountTotal = amountTotal
            self.shippingRate = shippingRate
            self.taxes = taxes
        }
    }
}
