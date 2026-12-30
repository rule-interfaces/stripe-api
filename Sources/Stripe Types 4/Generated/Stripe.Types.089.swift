public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountCardIssuingSettings: Hashable, Sendable, JSON.Coded {
        public var tosAcceptance: Stripe.CardIssuingAccountTermsOfService?

        public init(tosAcceptance: Stripe.CardIssuingAccountTermsOfService? = nil) {
            self.tosAcceptance = tosAcceptance
        }
    }
}
