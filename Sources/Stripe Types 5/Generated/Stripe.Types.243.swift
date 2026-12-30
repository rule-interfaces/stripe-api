public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionPaymentMethodOptionsBillie: Hashable, Sendable, JSON.Coded {
        public var companyDetails: Stripe.SubscriptionPaymentMethodOptionsBillieCompanyDetails?

        public init(companyDetails: Stripe.SubscriptionPaymentMethodOptionsBillieCompanyDetails? = nil) {
            self.companyDetails = companyDetails
        }
    }
}
