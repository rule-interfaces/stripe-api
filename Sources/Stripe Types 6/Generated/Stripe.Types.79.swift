public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodDetailsCardWalletLink: Hashable, Sendable, JSON.Coded {
        public var fundingSourceGroup: String?
        public var fundingSources: [Stripe.PaymentMethodDetailsLinkFundingSource]?

        public init(fundingSourceGroup: String? = nil, fundingSources: [Stripe.PaymentMethodDetailsLinkFundingSource]? = nil) {
            self.fundingSourceGroup = fundingSourceGroup
            self.fundingSources = fundingSources
        }
    }
}
