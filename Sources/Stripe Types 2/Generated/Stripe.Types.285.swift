public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalOnboardingLinkAppleTermsAndConditions: Hashable, Sendable, JSON.Coded {
        public var merchantDisplayName: String
        public var allowRelinking: Bool?

        public init(merchantDisplayName: String, allowRelinking: Bool? = nil) {
            self.merchantDisplayName = merchantDisplayName
            self.allowRelinking = allowRelinking
        }
    }
}
