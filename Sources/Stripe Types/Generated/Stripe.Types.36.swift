public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5
public import Stripe_Types_7

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentPagesCheckoutSessionTotalDetailsResourceBreakdown: Hashable, Sendable, JSON.Coded {
        public var discounts: [Stripe.LineItemsDiscountAmount]
        public var taxes: [Stripe.LineItemsTaxAmount]

        public init(discounts: [Stripe.LineItemsDiscountAmount], taxes: [Stripe.LineItemsTaxAmount]) {
            self.discounts = discounts
            self.taxes = taxes
        }
    }
}
