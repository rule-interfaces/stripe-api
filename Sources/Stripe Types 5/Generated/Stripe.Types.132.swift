public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PortalFlowsFlowSubscriptionCancel: Hashable, Sendable, JSON.Coded {
        public var subscription: String
        public var retention: Stripe.PortalFlowsRetention?

        public init(subscription: String, retention: Stripe.PortalFlowsRetention? = nil) {
            self.subscription = subscription
            self.retention = retention
        }
    }
}
