public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountTreasurySettings: Hashable, Sendable, JSON.Coded {
        public var tosAcceptance: Stripe.AccountTermsOfService?

        public init(tosAcceptance: Stripe.AccountTermsOfService? = nil) {
            self.tosAcceptance = tosAcceptance
        }
    }
}
