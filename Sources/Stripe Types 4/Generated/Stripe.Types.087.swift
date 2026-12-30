public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingClocksResourceStatusDetailsStatusDetails: Hashable, Sendable, JSON.Coded {
        public var advancing: Stripe.BillingClocksResourceStatusDetailsAdvancingStatusDetails?

        public init(advancing: Stripe.BillingClocksResourceStatusDetailsAdvancingStatusDetails? = nil) {
            self.advancing = advancing
        }
    }
}
