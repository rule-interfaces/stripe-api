public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentPagesCheckoutSessionTotalDetails: Hashable, Sendable, JSON.Coded {
        public var amountDiscount: Int64
        public var amountTax: Int64
        public var amountShipping: Int64?
        public var breakdown: Stripe.PaymentPagesCheckoutSessionTotalDetailsResourceBreakdown?

        public init(amountDiscount: Int64, amountTax: Int64, amountShipping: Int64? = nil, breakdown: Stripe.PaymentPagesCheckoutSessionTotalDetailsResourceBreakdown? = nil) {
            self.amountDiscount = amountDiscount
            self.amountTax = amountTax
            self.amountShipping = amountShipping
            self.breakdown = breakdown
        }
    }
}
