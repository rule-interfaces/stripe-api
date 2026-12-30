public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentPagesCheckoutSessionNameCollection: Hashable, Sendable, JSON.Coded {
        public var business: Stripe.PaymentPagesCheckoutSessionBusinessName?
        public var individual: Stripe.PaymentPagesCheckoutSessionIndividualName?

        public init(business: Stripe.PaymentPagesCheckoutSessionBusinessName? = nil, individual: Stripe.PaymentPagesCheckoutSessionIndividualName? = nil) {
            self.business = business
            self.individual = individual
        }
    }
}
