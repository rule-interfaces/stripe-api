public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalOnboardingLinkLinkOptions: Hashable, Sendable, JSON.Coded {
        public var appleTermsAndConditions: Stripe.TerminalOnboardingLinkAppleTermsAndConditions?

        public init(appleTermsAndConditions: Stripe.TerminalOnboardingLinkAppleTermsAndConditions? = nil) {
            self.appleTermsAndConditions = appleTermsAndConditions
        }
    }
}
