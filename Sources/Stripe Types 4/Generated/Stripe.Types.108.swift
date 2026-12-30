public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingCreditGrantsResourceScope: Hashable, Sendable, JSON.Coded {
        public var priceType: String?
        public var prices: [Stripe.BillingCreditGrantsResourceApplicablePrice]?

        public init(priceType: String? = nil, prices: [Stripe.BillingCreditGrantsResourceApplicablePrice]? = nil) {
            self.priceType = priceType
            self.prices = prices
        }
    }
}
