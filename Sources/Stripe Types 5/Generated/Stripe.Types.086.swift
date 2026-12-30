public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentLinksResourceNameCollection: Hashable, Sendable, JSON.Coded {
        public var business: Stripe.PaymentLinksResourceBusinessName?
        public var individual: Stripe.PaymentLinksResourceIndividualName?

        public init(business: Stripe.PaymentLinksResourceBusinessName? = nil, individual: Stripe.PaymentLinksResourceIndividualName? = nil) {
            self.business = business
            self.individual = individual
        }
    }
}
