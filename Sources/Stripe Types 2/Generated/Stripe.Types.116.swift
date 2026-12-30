public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PortalAfterExpirationCustomerLogin: Hashable, Sendable, JSON.Coded {
        public var expiresAt: Int64?

        public init(expiresAt: Int64? = nil) {
            self.expiresAt = expiresAt
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PortalFlowsFlowSubscriptionPause: Hashable, Sendable, JSON.Coded {
        public var subscription: String

        public init(subscription: String) {
            self.subscription = subscription
        }
    }
}
